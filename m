From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Mon, 16 Dec 2024 23:15:07 +0000
Message-ID: <364135.c2547090636@nixpkgs.nixlore.dev>
In-Reply-To: <364135@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#issuecomment-2547090636
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled the pinchflat service and it seems to work well, I'm archiving a channel now.  However, I haven't reviewed the code, just testing if it works or not. 

I do wonder if there is a way to automate the secrets file part, as that takes some additional manual set up that isn't clear if you never used pinchflat before.  Effectively I needed to install elixir, and generate the key by running an interactive ```iex``` session and running ```:crypto.strong_rand_bytes(64) |> Base.encode64() |> binary_part(0, 64)``` then saving the output to the secrets file.  Just a suggestion if possible for usability is to generate the secrets file if user doesn't supply one.  Just a personal suggestion, not something that would effect merging AFAIK. 

Other observations are the systemd log for the service is very verbose, and perhaps this is due to pinchflat itself I don't know.  I do notice you have LOG_LEVEL = "info" as an example one could use for extraConfig.  Perhaps enable a less verbose log level by default?

Again just my observations from an initial install/setup user perspective, not a review of the code or service implementation etc.  In a nutshell, it seems to install and function as intended, nice work!  

One other suggestion is perhaps note that the ```services.pinchflat.port``` is where user accesses the web gui, ie localhost:8945 by default, it may not be clear in the docs that that is where the user accesses pinchflat from.

This is a pretty cool tool though, nice job.  Another idea is make it so channels to archive can be supplied in the configuration.nix, similar to how the ollama service allows ppl to declare what models they want downloaded by passing them to services.ollama.loadModels.

From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Tue, 17 Dec 2024 07:40:10 +0000
Message-ID: <364135.c2547706138@nixpkgs.nixlore.dev>
In-Reply-To: <364135@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#issuecomment-2547706138
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder if there is a way to automate the secrets file part, as that takes some additional manual set up that isn't clear if you never used pinchflat before. Effectively I needed to install elixir, and generate the key by running an interactive `iex` session and running `:crypto.strong_rand_bytes(64) |> Base.encode64() |> binary_part(0, 64)` then saving the output to the secrets file. Just a suggestion if possible for usability is to generate the secrets file if user doesn't supply one. Just a personal suggestion, not something that would effect merging AFAIK.

I will add a note in the docs for the option. You can use any string longer than 64 bytes, it doesn't appear to matter if they were generated like you / the docs describe.

But I also just double-checked and it looks like adding a `RUN_CONTEXT=selfhosted` env var would make pinchflat not check for a user-supplied secret, so I'll add an option for that.

> Other observations are the systemd log for the service is very verbose, and perhaps this is due to pinchflat itself I don't know. I do notice you have LOG_LEVEL = "info" as an example one could use for extraConfig. Perhaps enable a less verbose log level by default?

Agreed, it's very verbose.

>  Another idea is make it so channels to archive can be supplied in the configuration.nix, similar to how the ollama service allows ppl to declare what models they want downloaded by passing them to services.ollama.loadModels.

I am afraid this one is not possible. The reason this can be done for e.g. ollama is that setting a `my:modelName` there simply executes `ollama pull my:modelName` on restart of the service, if that model is missing.
The `extraConfig` option added in this PR lets you set any and all of Pinchflat's settings, but pre-configuring the channels to download simply isn't one of them.

I checked the pinchflat repo, and it does not appear that such a feature request has been made in the past. But I honestly don't know if it even could be added at a reasonable amount of effort. Because it's not just the channels you need to define, you also need to define all the other download settings, as well as a media profile with all of *its* settings. These then need to be read in to the database, as well as have a mechanism to detect when old entries were removed, and so on.

I think this is just one of those services - like sonarr, jellyfin,... - that are sufficiently complex to configure that a fully stateless solution isn't feasible :(

But hey, thanks for your review! 🎉 I'll push the requested changes shortly.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sun, 31 Dec 2023 16:50:17 +0000
Message-ID: <277709.c1872992879@nixpkgs.nixlore.dev>
In-Reply-To: <277709@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#issuecomment-1872992879
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if all the settings are exclusive, one solution could be to replace the booleans with a string target and check the string with   checkListOfEnum "GPU target" [ "cuda" "rocm "openblas" ] ;

I'm not sure what exactly is the situation upstream wrt the interaction of these options, so in a way the bool flags might be justified. They let the end-user try the cursed things out, and we do communicate the supported variants using `broken`. Otherwise, I like the suggestion

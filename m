From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciiquarium-transparent: unstable-2023-02-19 -> 1.3
Date: Sun, 24 Mar 2024 15:07:27 +0000
Message-ID: <296976.rc1536839406@nixpkgs.nixlore.dev>
In-Reply-To: <296976.rc1536656342@nixpkgs.nixlore.dev>
References: <296976@nixpkgs.nixlore.dev> <296976.rc1536656342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296976#discussion_r1536839406
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciiquarium-transparent/package.nix b/pkgs/by-name/as/asciiquarium-transparent/package.nix
> @@ -3,32 +3,35 @@
> [...]
> +  version = "1.3";
> +
>    src = fetchFromGitHub {
>      owner = "nothub";
>      repo = "asciiquarium";
> -    rev = "653cd99a611080c776d18fc7991ae5dd924c72ce";
> -    hash = "sha256-72LRFydbObFDXJllmlRjr5O8qjDqtlp3JunE3kwb5aU=";
> +    rev = "${finalAttrs.version}";

oops
it is so common that versions have to be string interpolated because the tag is almost always called `v${version}`
i'll try to remember to fix it on the next update

From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitui: refactor, add `passthru.updateScript`, 0.26.3 -> 0.27.0
Date: Wed, 15 Jan 2025 19:13:54 +0000
Message-ID: <373583.rc1917214175@nixpkgs.nixlore.dev>
In-Reply-To: <373583.patch.caad529065c4@nixpkgs.nixlore.dev>
References: <373583@nixpkgs.nixlore.dev> <373583.patch.caad529065c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373583#discussion_r1917214175
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
> @@ -54,12 +61,16 @@ rustPlatform.buildRustPackage rec {
>      "--skip=keys::key_config::tests::test_symbolic_links"
>    ];
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=unstable" ];
> +  };

I don't see the benefit of this here. The turnaround for release candidates so far is very short -- of the 4 examples thusfar, two have lasted 2 days, the others were superseded on the same day. It would seem that this would just introduce churn. Do we really need to do that?

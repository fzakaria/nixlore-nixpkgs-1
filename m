From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: fix extraPolicies
Date: Mon, 14 Apr 2025 17:29:31 +0000
Message-ID: <398612.rc2042602434@nixpkgs.nixlore.dev>
In-Reply-To: <398612.patch.192322405022@nixpkgs.nixlore.dev>
References: <398612@nixpkgs.nixlore.dev> <398612.patch.192322405022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398612#discussion_r2042602434
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -521,7 +521,7 @@ let
>  
>            extraPoliciesFiles=(${builtins.toString extraPoliciesFiles})
>            for extraPoliciesFile in "''${extraPoliciesFiles[@]}"; do
> -            jq -s '.[0] * .[1]' "$POL_PATH" $extraPoliciesFile > .tmp.json
> +            jq -s '.[0] * .[1]' "$extraPoliciesFile $POL_PATH" > .tmp.json

These were two separate args, and now it's a single one (note the quotes). Is that an intended change?

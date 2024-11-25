From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factoriolab: init at 3.8.1
Date: Mon, 25 Nov 2024 17:35:54 +0000
Message-ID: <358014.rc1857026119@nixpkgs.nixlore.dev>
In-Reply-To: <358014.rc1856549796@nixpkgs.nixlore.dev>
References: <358014@nixpkgs.nixlore.dev> <358014.rc1856549796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358014#discussion_r1857026119
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  npmDepsHash = "sha256-FX9zxq3kIQ5nxEPW57X53novtCFBPV5w9jg882EC2Lo=";
> +  postPatch = ''
> +    ${lib.getExe jq} '.projects.factoriolab.architect.build.options += { "optimization": {"fonts": false } }' ./angular.json > angular.json.new
> +    mv -f angular.json.new angular.json
> +  '';
> +  dontFixup = true;

Sorry, I think Github's way of displaying review comments (with 3 lines of context before) made it ambiguous:
I was asking for a comment explaining why `dontFixup` is necessary... but thanks for adding one explaining `postPatch`, that was a good call regardless  :sweat_smile:

From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 17:32:00 +0000
Message-ID: <371906.rc1983785484@nixpkgs.nixlore.dev>
In-Reply-To: <371906.rc1976060487@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.rc1976060487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983785484
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +      package = statping-ng;
> +    };
> +  };
> +  checkPhase = '''';
> +  postFixup = ''
> +    while read line; do
> +      remove-references-to -t $offlineCache "$line"
> +    done < <(find $out -type f -name '*.js.map' -or -name '*.js')

you are right I missed that removeReferencesTo, I was taking a look at the way grafana was packaged, since they were kind of similar applications in the sense of being js + go and I saw that removeReferencesTo but taking a look at it I most certainly dont need

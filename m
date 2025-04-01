From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-solaredge-exporter: init at 0.1.5
Date: Tue, 01 Apr 2025 21:12:12 +0000
Message-ID: <395123.rc2023684391@nixpkgs.nixlore.dev>
In-Reply-To: <395123.patch.513920a9968a@nixpkgs.nixlore.dev>
References: <395123@nixpkgs.nixlore.dev> <395123.patch.513920a9968a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395123#discussion_r2023684391
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix b/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';
> +  };
> +
> +  # do not use real BuildDate, but fixed imagenary (commit date) for binary reproducibility
> +  preBuild = ''
> +    ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
> +  '';

could we just do 1970-01-01 to make the closure smaller/remove the .git/simplify things a bit? Does the build date really matter?

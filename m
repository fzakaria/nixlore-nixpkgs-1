From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Tue, 16 Apr 2024 17:59:58 +0000
Message-ID: <298757.rc1567756588@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.ca12846a5903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1567756588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_uptime/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-0zOvaVWCFKlbblGyObir1QI0cU186J6y1+0ki/+KCaM=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = "ln -sr $out/libexec $out/bin";

```suggestion
  postInstall = ''
    ln -sr $out/libexec $out/bin
  '';
```

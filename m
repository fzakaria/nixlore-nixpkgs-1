From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.openbsd_snmp3_check: init at 0.55
Date: Tue, 29 Oct 2024 19:24:36 +0000
Message-ID: <349598.rc1821415357@nixpkgs.nixlore.dev>
In-Reply-To: <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
References: <349598@nixpkgs.nixlore.dev> <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349598#discussion_r1821415357
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir --parents $out/bin
> +    install --mode=0755 openbsd_snmp3.py $out/bin
> +    runHook postInstall
> +  '';

What do you think about simplifying the installPhase into this?

```suggestion
  postInstall = ''
    install -Dm555 openbsd_snmp3.py $out/bin/openbsd_snmp3.py
  '';
```

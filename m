From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Fri, 11 Jul 2025 13:39:01 +0000
Message-ID: <423835.rc2200777701@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2200777701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -0,0 +1,185 @@
> [...]
> +  postInstall = ''
> +    rm -rf $out/share/clickhouse-test
> +
> +    sed -i -e '\!<log>/var/log/clickhouse-server/clickhouse-server\.log</log>!d' \
> +      $out/etc/clickhouse-server/config.xml
> +    substituteInPlace $out/etc/clickhouse-server/config.xml \
> +      --replace-fail "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>"
> +    substituteInPlace $out/etc/clickhouse-server/config.xml \

```suggestion
      --replace-fail "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>" \
```

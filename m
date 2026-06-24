From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.openbsd_snmp3_check: use versionCheckHook
Date: Wed, 24 Jun 2026 23:07:17 +0000
Message-ID: <361085.rc3470828638@nixpkgs.nixlore.dev>
In-Reply-To: <361085.patch.2d0447130cb6@nixpkgs.nixlore.dev>
References: <361085@nixpkgs.nixlore.dev> <361085.patch.2d0447130cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361085#discussion_r3470828638
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
> @@ -22,11 +21,10 @@ python3Packages.buildPythonApplication rec {
>      install -Dm755 openbsd_snmp3.py $out/bin/openbsd_snmp3.py
>    '';

```suggestion
postPatch = ''
   # The help epilog contains ASCII art with backslashes, which triggers
   # SyntaxWarning: invalid escape sequence under newer Python versions.
   substituteInPlace openbsd_snmp3.py \
     --replace-fail "epilog = '''" "epilog = r'''"
 '';

postInstall = ''
   install -Dm755 openbsd_snmp3.py $out/bin/openbsd_snmp3.py
 '';
```

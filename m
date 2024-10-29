From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.openbsd_snmp3_check: init at 0.55
Date: Tue, 29 Oct 2024 19:19:43 +0000
Message-ID: <349598.rc1821410251@nixpkgs.nixlore.dev>
In-Reply-To: <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
References: <349598@nixpkgs.nixlore.dev> <349598.patch.12f09fab2e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349598#discussion_r1821410251
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix b/pkgs/servers/monitoring/nagios-plugins/openbsd_snmp3_check/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "openbsd_snmp3_check";
> +    rev = "v${version}";
> +    hash = "sha256-qDYANMvQU72f9wz8os7S1PfBH08AAqhtWLHVuSmkub4=";
> +  };
> +
> +  buildInputs = [
> +    python3
> +  ];

I believe the supported way to package a simple Python script is to use `pyproject = false`:

```suggestion
python3Packages.buildPythonApplication rec {
  pname = "openbsd_snmp3_check";
  version = "0.55";
  pyproject = false;

  src = fetchFromGitHub {
    owner = "alexander-naumov";
    repo = "openbsd_snmp3_check";
    rev = "v${version}";
    hash = "sha256-qDYANMvQU72f9wz8os7S1PfBH08AAqhtWLHVuSmkub4=";
  };
  
```

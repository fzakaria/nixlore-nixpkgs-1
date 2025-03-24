From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp: Type of services.xrdp.port
Date: Mon, 24 Mar 2025 23:17:51 +0000
Message-ID: <385448.c2749606917@nixpkgs.nixlore.dev>
In-Reply-To: <385448@nixpkgs.nixlore.dev>
References: <385448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385448#issuecomment-2749606917
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround i am using:

```
  systemd = {
  	services.xrdp = {
  	  serviceConfig = {
  	  	ExecStart = lib.mkForce "${pkgs.xrdp}/bin/xrdp --nodaemon --port vsock://-1:3389 --config /etc/xrdp/xrdp.ini";
  	  };
  	};
  };
```

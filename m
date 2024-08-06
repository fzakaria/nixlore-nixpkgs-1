From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNSproxy as Quic server scenario
Date: Tue, 06 Aug 2024 19:58:58 +0000
Message-ID: <331797.c2272045628@nixpkgs.nixlore.dev>
In-Reply-To: <331797@nixpkgs.nixlore.dev>
References: <331797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331797#issuecomment-2272045628
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ser Are you using flakes? If so, you should be able to add a new input and import my module directly:

```nix
{ inputs }:
{
	disabledModules = ["services/networking/dnsproxy.nix"];
	imports = [
		(inputs.nixpkgs-dnsproxy + "/nixos/modules/services/networking/dnsproxy.nix")
	];
	
	services.dnsproxy = {
		// ...
	};
}
```

If you are not, I think a similar thing can be achieved through channels.
As a last resort, you can always copy the module manually and import it from a local file.

Otherwise just wait until it gets merged :)

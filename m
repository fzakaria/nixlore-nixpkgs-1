From: "bearmannl" <bearmannl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Thu, 17 Sep 2026 16:06:44 +0000
Message-ID: <279870.c5717497105@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-5717497105
X-GitHub-Login: bearmannl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just started using the azure-cli / bicep in NixOS and hit this exact issue.

I can confirm that the following does work:
- Add `environment.systemPackages [ pkgs.azure-cli pkgs.bicep ];` to your nixos config/flake;
- Run `az config set bicep.use_binary_from_path=True`.
  - *Side note, it does trigger the experimental warning, `Command group 'config' is experimental and under development. Reference and support levels: https://aka.ms/CLI_refstatus`.*

As per the previous comment from ~1 year ago, the azure-cli build is not broken at this point (in the 26.05 release channel at least). So the az config unblocked me for now. Hope it helps to anyone still looking for a resolution.

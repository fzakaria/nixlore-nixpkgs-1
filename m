From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 08 Feb 2025 18:58:07 +0000
Message-ID: <359365.c2645903567@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2645903567
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again @codgician,

I do confirm the workaround works for `runShellScript` for the 1st issue.

Were you able to test the API provisioning, provisioning using the Azure API is not working for me (or I'm doing something wrong), I haven't seen any errors but here is what I've defined in my config to use it (after reading this https://github.com/codgician/nixpkgs/blob/1460db45f63a3d402aaff35b7463805c2b6d98a1/nixos/modules/virtualisation/waagent.nix#L83-L96)

I've added to the machine configuration this :
```nix
  services.waagent = { 
    enable = true;
    settings = {
      Provisioning.Enable = true;
      Agent = "waagent";
      AutoUpdate.Enable = true;
    };
  };
```

The password isn't set to the one defined initially and neither the ssh public key, I'd probably need to check if there are some logs file from `waagent` written somewhere to see the failure/errors.

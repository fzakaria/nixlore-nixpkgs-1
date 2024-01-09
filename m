From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh PasswordAuthentication should default to "false"
Date: Tue, 09 Jan 2024 12:56:11 +0000
Message-ID: <279808.c1883020684@nixpkgs.nixlore.dev>
In-Reply-To: <279808@nixpkgs.nixlore.dev>
References: <279808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279808#issuecomment-1883020684
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People might not necessarily have SSH keys enabled (especially so if you're trying to SSH into a minimal install ISO for NixOS) and...

This is trivial to change in `configuration.nix`:

```
  services.openssh = {
    enable = true;

    # require public key authentication for better security
    settings.PasswordAuthentication = false;
    settings.KbdInteractiveAuthentication = false;
    settings.PermitRootLogin = "no";
  };
```

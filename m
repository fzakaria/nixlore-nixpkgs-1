From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers.cdi.dynamic.nvidia with docker_25 does not enable gpu use in containers
Date: Tue, 23 Apr 2024 17:31:49 +0000
Message-ID: <305312.c2072995801@nixpkgs.nixlore.dev>
In-Reply-To: <305312@nixpkgs.nixlore.dev>
References: <305312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305312#issuecomment-2072995801
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! I was able to reproduce your issue (thank you for the detailed description @collinarnett!), and I can also confirm that adding the following to my NixOS configuration fixed it:

```nix
virtualisation.docker.daemon.settings = {
  features = {
    cdi = true;
  };
};
```

Now I'm going to open a PR to fix this problem, so that CDI works out of the box for Docker users as well.

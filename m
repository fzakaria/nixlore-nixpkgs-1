From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencomposite: unstable-2023-09-11 -> unstable-2023-12-28
Date: Thu, 04 Jan 2024 02:19:37 +0000
Message-ID: <274529.c1876219055@nixpkgs.nixlore.dev>
In-Reply-To: <274529@nixpkgs.nixlore.dev>
References: <274529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274529#issuecomment-1876219055
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll hopefully be able to try this out later today. Were you able to start a Steam game using this?

> I don't think it's a good idea to constantly keep fast-moving packages like Monado and OpenComposite up-to-date. I had this idea for a while but finally decided to work on it, so now I have an automatically updating overlay for XR/AR/VR apps: https://github.com/Scrumplex/nixpkgs-xr

I personally don't think we need a separate repo for this. While development does happen quickly, it doesn't appear to be particularly unstable from the packaging side as evidenced by the fact that you were able to do an update after >3 months by simply bumping the src. Other projects switch frameworks and/or language a couple times in that time frame.  

I think we should be able to keep up with it with maybe the help of a little automation and that's certainly less of a hassle to set up and maintain than a nix-community repo for like two packages?

This appears to do the trick for opencomposite:

```Nix
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```

    nix-shell maintainers/scripts/update.nix --argstr package opencomposite

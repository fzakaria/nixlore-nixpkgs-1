From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Sun, 05 Jan 2025 16:12:38 +0000
Message-ID: <346016.c2571675974@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2571675974
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 
This did not work
```nix
systemd.services.homepage-dashboard.environment = {
  HOMEPAGE_BUILDTIME = pkgs.homepage-dashboard.version;
};
```

This does:
```nix
systemd.services.homepage-dashboard.serviceConfig = {
  ExecStartPre = ''
    ${pkgs.bash}/bin/bash -c "rm -rf $CACHE_DIRECTORY/homepage"
  '';
};
```

Through my digging the problem is in NextJS.  They do not have a configurable cache - they write cache to their build directory.   It has been asked for but they are not interested in doing it (or letting it happen).  It seems they want containerized deploys or to host on their platform.

https://github.com/vercel/next.js/discussions/58864

It is not designed for immutable deployment, and nixpkgs patches this behaviour in this package yet they [state](https://nextjs.org/docs/app/api-reference/config/next-config-js/distDir):

> distDir should not leave your project directory. For example, ../build is an invalid directory.

I'm leaning toward anything NextJS should not be in nixpkgs unless that changes.  I would suggest running anything NextJS as a container.

Anyway -- just my .02

From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS : Unable to add extensions
Date: Mon, 04 Dec 2023 06:42:53 +0000
Message-ID: <271721.c1837933166@nixpkgs.nixlore.dev>
In-Reply-To: <271721@nixpkgs.nixlore.dev>
References: <271721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271721#issuecomment-1837933166
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would (as @Stunkymonkey) states require quite some work.

We would need to add something like 
```nix
{
  services.freshrss.package = pkgs.freshrss.withExtensions(e: [
    e.extensionName1
    e.extensionName2
  ]);
}
```

Then we also would probably want to look into packaging extensions. It's of course something that would be cool to have. However, I'm not having the time to spend that kind of time on FreshRSS at the moment.

However. I think there could be a way that is less handy:
```nix
{
  services.freshrss.package = pkgs.freshrss.overrideAttrs(oa: {
    postInstall = ''
      cp ${./your-local-directory-with-extensions} $out/somewhere-where-they-are-read-in-the-package
    '';
  });
}
```

Then you can download them yourself and have them in a folder and copy them in during the build. Of course it's not optimal, however, it's easy to implement right away.

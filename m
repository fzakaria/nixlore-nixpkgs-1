From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Blender Extensions
Date: Mon, 09 Dec 2024 00:07:33 +0000
Message-ID: <363152.c2526526710@nixpkgs.nixlore.dev>
In-Reply-To: <363152@nixpkgs.nixlore.dev>
References: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152#issuecomment-2526526710
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This I think will work, but triggers a rebuild:

```
(final: prev: {
  blender =
    (prev.blender.override { cudaSupport = true; }).overrideAttrs
    (oldAttrs: {
      pythonPath = oldAttrs.pythonPath
        ++ (with prev.blender.pythonPackages; [ diffusers ]);
    });
})
```

Isn't there an easy override I can use? Or do I have to use `PYTHONPATH=/path/to/extra/pythondeps ` which looks not so declarative.

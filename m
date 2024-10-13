From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wolfram: rename from mathematica for version >= 14.1.0
Date: Sun, 13 Oct 2024 17:00:06 +0000
Message-ID: <347648.c2409050745@nixpkgs.nixlore.dev>
In-Reply-To: <347648@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648#issuecomment-2409050745
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mathematica in the description needs to be held longer because Wolfram Mathematica is still used on the products page despite the download link being renamed to `WolframApp`. 

![image](https://github.com/user-attachments/assets/ec686eee-8019-4e05-8da2-16253c50f628)

@doronbehar `nix search` works as expected as per the example below:

```
$ nix search . wolfram 2>/dev/null
... ...
* legacyPackages.x86_64-linux.mathematica-webdoc (14.0.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.mathematica-webdoc-cuda (14.0.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.wolfram (14.1.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.wolfram-cuda (14.1.0)
  Wolfram Mathematica computational software system
... ...
* legacyPackages.x86_64-linux.wolfram-webdoc (14.1.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.wolfram-webdoc-cuda (14.1.0)
  Wolfram Mathematica computational software system

$ nix search . mathematica 2>/dev/null
... ...
* legacyPackages.x86_64-linux.mathematica-webdoc (14.0.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.mathematica-webdoc-cuda (14.0.0)
  Wolfram Mathematica computational software system
... ...
* legacyPackages.x86_64-linux.wolfram (14.1.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.wolfram-cuda (14.1.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.wolfram-webdoc (14.1.0)
  Wolfram Mathematica computational software system

* legacyPackages.x86_64-linux.wolfram-webdoc-cuda (14.1.0)
  Wolfram Mathematica computational software system
```

The missing of `mathematica` and `mathematica-cuda` is due to the issue fixed in #346696; they will be shown once it is merged.

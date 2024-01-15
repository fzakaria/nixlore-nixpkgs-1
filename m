From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.onnx
Date: Mon, 15 Jan 2024 20:28:34 +0000
Message-ID: <281065.c1892732744@nixpkgs.nixlore.dev>
In-Reply-To: <281065@nixpkgs.nixlore.dev>
References: <281065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281065#issuecomment-1892732744
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks like an abseil-cpp error, this compilation seems to need cpp 17 and lacking it.
it seems the fix is going to be to have something like
```
    abseil-cpp = abseil-cpp.override {
      cxxStandard = "17";
    };
```
most likely in the argument passed to onnx.

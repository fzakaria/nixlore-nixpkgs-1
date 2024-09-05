From: "FalseDev" <FalseDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keras package no longer imports in python environment
Date: Thu, 05 Sep 2024 08:22:29 +0000
Message-ID: <314235.c2330908172@nixpkgs.nixlore.dev>
In-Reply-To: <314235@nixpkgs.nixlore.dev>
References: <314235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314235#issuecomment-2330908172
X-GitHub-Login: FalseDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `tf.keras` to work as expected using

```nix
my-python-packages = ps: with ps; [
  tensorflow-bin
  (keras.override {
       tensorflow = tensorflow-bin;
  })
];
```

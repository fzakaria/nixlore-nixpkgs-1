From: "s1n7ax" <s1n7ax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: reliable downloads for large blobs (e.g. 4GiB)
Date: Wed, 17 Jan 2024 07:20:11 +0000
Message-ID: <281101.c1895220953@nixpkgs.nixlore.dev>
In-Reply-To: <281101@nixpkgs.nixlore.dev>
References: <281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281101#issuecomment-1895220953
X-GitHub-Login: s1n7ax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge 

> Do you get the same effective bandwidth with curl and axel? Can you achieve the same results by passing curlOpts to fetchurl? I won't be surprised to learn nvidia sets timeouts on the downloads.
 
Axel was little faster downloading the packages with multiple connections but I don't have any numbers.


Apparently now tensorflow downloads all the cuda & cudnn libraries when using `pip install tensorflow[and-cuda]`. Just setting path to `${pkgs.stdenv.cc.cc.lib}/lib` and `"${pkgs.linuxPackages.nvidiaPackages.stable}/lib` was enough to use Tensorflow with GPU (cudnn doesn't work due to https://github.com/tensorflow/tensorflow/issues/62075).

I will try this with `davinci-resolve` with bit more debug information like total time and bandwidth. What flags would you suggest adding to `curlOpts`?

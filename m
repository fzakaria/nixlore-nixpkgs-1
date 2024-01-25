From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 19:53:41 +0000
Message-ID: <282184.c1910892781@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910892781
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does that make sense?
> 
> Yup, exactly what I was thinking! Though I have a sneaking suspicion that CUDA versions outside of 11.8 / 12.2 might work. Sometimes they'll attempt to `dlopen` `libcudart.so.11.8` and then try `libcudart.so.11`, and so forth. So we should try seeing if other CUDA versions work too.

It seems that the version of cudnn is not a requirement. Binary built with `cudnn` 8.6 can work with 8.9 at runtime.

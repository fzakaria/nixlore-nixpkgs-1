From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sat, 12 Oct 2024 12:16:16 +0000
Message-ID: <272838.c2408543152@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2408543152
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * python311Packages.keras

Thanks!

It turns out that `keras` and thus also its reverse dependencies couldn't be built because TF 2.14.0 needs special handling of `ml-dtypes` and Python cannot handle `keras` and TF importing different versions of the same package.

I got `keras` built by allowing TF to export the `ml-dtypes` it uses, and having `keras` pick up that export if it exists.

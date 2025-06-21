From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Sat, 21 Jun 2025 00:28:02 +0000
Message-ID: <335605.c2993191268@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-2993191268
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, having a quick glance at your error in fact it seems that you've overridden the existing cmake flags. In reality you should set `cmakeFlags = originalAttrs.cmakeFlags + [ "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}" ];`

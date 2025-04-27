From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Sun, 27 Apr 2025 13:55:42 +0000
Message-ID: <396716.c2833471776@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2833471776
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  then an update was pushed to a seperate package like the nvidia drivers which broke it.

The problem is that the nvidia drivers arent blocking for a kernel release, and those updates get backported. So if you use 'latest' kernel you quite often get issues like this near the end of a release lifecycle.

We could try backporting driver updates to support newer kernels, but the problem is that the nvidia drivers need to match the running kernel version, not whatever version was just built otherwise you get a lot of version mismatch errors until you do a full restart.

Advise for now is to not use bleeding-edge kernel versions, or to use the `mkDriver` helper to use a 'newer' driver than those available on the stable branch.

From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: init at 2.5.a21e075.3
Date: Thu, 05 Jun 2025 18:23:01 +0000
Message-ID: <411736.c2945596232@nixpkgs.nixlore.dev>
In-Reply-To: <411736@nixpkgs.nixlore.dev>
References: <411736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2945596232
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think our bitcode files are much smaller than for example arch and fedora because we're using some kind of newer offload bundler compression in our tree. Not sure. I got all examples working too. I just passed -DNO_ENCRYPT=ON to cmake to avoid rebuilding that tool (fedora also does this) needed for encryption, and to avoid the gcc nativeBuildInput. I also added a gpuTargets parameter, and a postPatch section that patches the python scripts to honor that setting. I can submit PR for that separately once this is merged though

From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Sat, 21 Dec 2024 22:40:28 +0000
Message-ID: <366109.c2558258817@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2558258817
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think escriptorium only uses GPU when training either a segmentation or recognition (OCR) model. I think for that, create a document with some annotations, select the page(s) in the document view, and click train. It's not the most intuitive piece of software, and I've only looked into it for a few days, too. Presumably would also be somehow possible from the command line...

I could dig a bit further given the error message:

`Could not load library libcudnn_cnn_infer.so.8. Error: libcuda.so: cannot open shared object file: No such file or directory`

I'm not in front of a keyboard now so I can't check, but it sounds like maybe `libcudnn_cnn_infer.so.8` just has a `DT_NEEDED` (i.e. is linked against) `libcuda.so`? This would be a clear indication that nothing that uses it can work. Generally I'd be surprised if any software that uses libcudnn_cnn_infer.so doesn't fail in the same way.

OTOH libcuda.so is present in `/usr/local/nvidia/lib` since the entire nvidia-x11 gets mounted there.

Is there some clear purpose for having both `/nix/store/...-nvidia-x11*/` and `/usr/local/nvidia/lib`, and only the first of those in ld.so.conf.d? In this case, having the other path in ld.so path would solve the problem, but I don't know what problems it would cause.

I can see from the CDI file that it picks specific files to be put in /nix/store and the whole directory in /usr/local/nvidia/lib.

Sorry for not being able to give an easier reproducer now :(

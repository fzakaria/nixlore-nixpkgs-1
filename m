From: "dinvlad" <dinvlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.7.0 -> 3.16.0
Date: Fri, 09 May 2025 22:32:58 +0000
Message-ID: <404480.c2867992302@nixpkgs.nixlore.dev>
In-Reply-To: <404480@nixpkgs.nixlore.dev>
References: <404480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404480#issuecomment-2867992302
X-GitHub-Login: dinvlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @thomasjm 

As mentioned above, I've ran an example `docker run` command with the updated Kata runtime:
```
➜ docker run --rm -it --runtime io.containerd.kata.v2 alpine
# uname -r
6.12.22
```
While running this in interactive mode, in another terminal I can see:
```
➜ ps aux | grep containerd-shim-kata
root     1842864  7.2  0.0 1938156 40876 ?       Sl   18:29   0:00 /nix/store/7s9q69sn8d95xg9rzdnh2h5hnck60q4z-kata-runtime-3.16.0/bin/containerd-shim-kata-v2 -namespace moby -address /var/run/docker/containerd/containerd.sock -publish-binary  -id 4d7ab173359f327a77fb9a3edb22bc0107ee56560e6b11f5482dd622ee41c492
```
Does that suffice?

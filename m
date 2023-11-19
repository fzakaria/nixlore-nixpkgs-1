From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 1.0.0 -> unstable-2023.11.18
Date: Sun, 19 Nov 2023 11:00:24 +0000
Message-ID: <268443.c1817819997@nixpkgs.nixlore.dev>
In-Reply-To: <268443@nixpkgs.nixlore.dev>
References: <268443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268443#issuecomment-1817819997
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to use static file endpoint instead? in this case it would be https://dec05eba.com/snapshot/gpu-screen-recorder.git.r417.ba111dc.tar.gz and https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r174.efa4ce6.tar.gz . The git endpoint is mainly meant for development and it's significantly slower than the /snapshot/ tar file (especially since fetchGit doesn't do shallow copy).
Also you get the last part of that path (the r174.efa4ce6 part) by running `printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"` in the git repo

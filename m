From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Fri, 21 Mar 2025 02:52:57 +0000
Message-ID: <299174.c2742121015@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-2742121015
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS 24.11 and I'm seeing the same symptoms as https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-2022795831. However if I build VLC from master it will fail the same way when setting `VDPAU_TRACE=1`. It looks like the version from 24.11 fails to load `libvdpau_trace.so.1` and recovers by disabling VDPAU, thus working around the problem. The precompiled binary may have handled that differently. The version from master seems to have fixed `libvdpau_trace.so.1` (https://github.com/NixOS/nixpkgs/pull/367290), so it's failing the same way
The good thing is that it generates the traces. The not good thing is I don't know how to read it 😅
[vlc.log](https://github.com/user-attachments/files/19380142/vlc.log)

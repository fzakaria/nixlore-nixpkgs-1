From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 12:35:07 +0000
Message-ID: <300764.r2230080786@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#pullrequestreview-2230080786
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully produced a decodable HEVC video using:

    LD_LIBRARY_PATH=$(nix-build -A amf)/lib/ $(nix-build -A ffmpeg-full)/bin/ffmpeg -f lavfi -i testsrc -t 10 -c:v hevc_amf -y /tmp/foo.mkv

(I presume you'd place `amf` in the system-wide driver path in an actual deployment.)

Reviewed-by: Atemu <Atemu@users.noreply.github.com>

From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender segmentation fault with Nvidia card (regression)
Date: Fri, 06 Sep 2024 13:17:31 +0000
Message-ID: <340080.c2334037656@nixpkgs.nixlore.dev>
In-Reply-To: <340080@nixpkgs.nixlore.dev>
References: <340080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340080#issuecomment-2334037656
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce. Some initial triage notes:

- UI on non-Nvidia is okay
- Any use of Nvidia GPU seems to fail, including just rendering
- Crashes with `--factory-startup`
- Running with `env -u WAYLAND_DISPLAY blender` also crashes, so doesn’t seem to be a Wayland issue (GPU rendering also failing suggests the same)
- CPU rendering is fine
- I don’t have non-Nvidia GPUs capable of Blender GPU rendering to test those
- Initial search through upstream issues is not enlightening
- Runs okay with upstream’s compiled binary

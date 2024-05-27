From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: unstable-2023-11-18 -> unstable-2024-05-21
Date: Mon, 27 May 2024 21:43:43 +0000
Message-ID: <315118.c2134073967@nixpkgs.nixlore.dev>
In-Reply-To: <315118@nixpkgs.nixlore.dev>
References: <315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315118#issuecomment-2134073967
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpu-screen-recorder-gtk should also be updated at the same time to the latest version as it might not work correctly if it doesn't match the version of gpu-screen-recorder.

libxfixes should be added as a new dependency (for cursor capture when recording a single window on x11).
Also would it be possible to add support for this as well? https://github.com/NixOS/nixpkgs/issues/275481 if cap_sys_admin+ep capability is added for gsr-kms-server then a popup asking for password wont show up everytime you try to record on amd/intel or on wayland, which is useful for starting replay on system startup and it also makes it less annoying to use.
cap_sys_nice+ep capability can also be added on gpu-screen-recorder binary which improves screen recording performance when the game you are recording is drops below the recording video fps target, especially when you record with constant framerate mode.

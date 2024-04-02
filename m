From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Tue, 02 Apr 2024 07:38:59 +0000
Message-ID: <266804.c2031287635@nixpkgs.nixlore.dev>
In-Reply-To: <266804@nixpkgs.nixlore.dev>
References: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804#issuecomment-2031287635
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, plymouth deliberately refuses to use  simpledrm devices. You can use `plymouth.use-simpledrm` to override this, but I *think* this has the drawback that once `amdgpu` (or your equivalent) loads, the splash dies and never recovers. I'm not sure that's how that's working though.

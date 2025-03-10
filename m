From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox_4_2: 4.2.3 -> 4.2.5
Date: Mon, 10 Mar 2025 18:00:25 +0000
Message-ID: <388515.c2711407059@nixpkgs.nixlore.dev>
In-Reply-To: <388515@nixpkgs.nixlore.dev>
References: <388515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388515#issuecomment-2711407059
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I know why the tests pass on CI… The CI tries to evaluate packages in `netbox_4_2.passthru.tests`, but it fails because the `netbox-upgrade` test depends on an insecure package.

So the evaluation fails, and the CI ignores those tests instead of failing

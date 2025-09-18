From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Thu, 18 Sep 2025 00:52:05 +0000
Message-ID: <414391.c3305007719@nixpkgs.nixlore.dev>
In-Reply-To: <414391@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#issuecomment-3305007719
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures aren't from the PR, if you look at the logs for the devShellTools failure it runs out of space, and the issue also occurs on [master](https://hydra.nixos.org/eval/1818601?filter=devshelltools&compare=1818594&full=#tabs-still-fail).
https://github.com/user-attachments/assets/da57b963-0cd5-4136-ad18-ce27591e9c98
Looking at the logs for aarch64-linux reveals the system used for nixpkgs-review-gha is built without kvm support, which is responsible for the 4 additional failures.
https://github.com/user-attachments/assets/130225fe-c646-4c2f-b9be-97026de7a1f7
https://github.com/user-attachments/assets/fa41a09a-3a89-43d8-818a-1f4498cdb126
https://github.com/user-attachments/assets/2991fa73-99c5-4066-ae9b-e10d4df7802b
The PR has no relevance to Darwin, but there seems to be a configuration issue for nixpkgs-review-gha there too.
https://github.com/user-attachments/assets/3fe74832-62fd-4f2f-9015-ebd10c5a3d92

Should be ready for merge.

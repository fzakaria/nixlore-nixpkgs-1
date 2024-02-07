From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.gitlab: loosen the coupling of gitlab services to postgresql and redis
Date: Wed, 07 Feb 2024 13:59:24 +0000
Message-ID: <286532.c1932109774@nixpkgs.nixlore.dev>
In-Reply-To: <286532@nixpkgs.nixlore.dev>
References: <286532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286532#issuecomment-1932109774
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Thanks for catching the bug in the test. The binding of gitlab-config to gitlab-db-config apparently was aimed in the right direction, as I did that to ensure gitlab-config is stopped when gitlab is stopped after backup and thus ready to be started again and initialise files at the next start.
But given the implications you explained well, adjusting the manual stop calls in the test is the better solution indeed.

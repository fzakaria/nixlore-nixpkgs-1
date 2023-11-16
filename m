From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2-2.13.33 failing due to urllib3 2.0
Date: Thu, 16 Nov 2023 15:03:31 +0000
Message-ID: <267864.c1814631528@nixpkgs.nixlore.dev>
In-Reply-To: <267864@nixpkgs.nixlore.dev>
References: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864#issuecomment-1814631528
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, and now that I run strace I see it actually using the wrong urllib3. Some more investigation revealed the problem was with my `PYTHONPATH` that I had set to include a different copy of urllib3 that I had installed. So there's no problem at all -- sorry for the time waste!

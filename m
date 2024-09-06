From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.10.1 -> 0.11.0
Date: Fri, 06 Sep 2024 23:55:16 +0000
Message-ID: <340142.c2334949121@nixpkgs.nixlore.dev>
In-Reply-To: <340142@nixpkgs.nixlore.dev>
References: <340142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340142#issuecomment-2334949121
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donovanglover I'm unable to reproduce locally when installing to the completions directory:

![image](https://github.com/user-attachments/assets/e2d1f35c-6699-45ab-99fd-dc593d7b0a09)

Are you sure just `source` on the completion script is a valid way to check it? Seems like it requires fish calling it with arguments or context, which fills commands[1] and allows the script to call lutgen and generate completions. In your `source lutgen.fish`, commands[1] is undefined, and thus it's trying to run the first argument to print the dynamic completions as the binary

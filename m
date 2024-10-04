From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.litellm: 1.53.9 -> 1.58.1
Date: Fri, 04 Oct 2024 03:00:28 +0000
Message-ID: <345561.c2392702434@nixpkgs.nixlore.dev>
In-Reply-To: <345561@nixpkgs.nixlore.dev>
References: <345561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345561#issuecomment-2392702434
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @taha-yassine do you have time to test aider on this version of litellm by any chance ? Just want to make sure it works before merging.

Sorry for the late reply. I just tested the PR and it breaks aider again for a very similar reason as before, probably due to a new refactoring of the code.
```
  File "/nix/store/abiydv16vbxinal0w6r053x8gikc7d69-aider-chat-0.57.0/lib/python3.11/site-packages/aider/sendchat.py", line 30, in retry_exceptions
    litellm.llms.anthropic.chat.AnthropicError,
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
I think we should wait for upstream to catch up before merging.

On another note, I stopped using aider so I don't think I can continue testing/maintaining it moving forward. It would be great if a volunteer that frequently uses it could take over.

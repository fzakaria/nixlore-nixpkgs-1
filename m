From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: 0.54.0 -> 0.56.0
Date: Fri, 13 Sep 2024 01:40:34 +0000
Message-ID: <341015.c2347864942@nixpkgs.nixlore.dev>
In-Reply-To: <341015@nixpkgs.nixlore.dev>
References: <341015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341015#issuecomment-2347864942
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A dependency seems broken (litellm?) with `nix run github:nixos/nixpkgs/pull/341015/head#aider-chat --sandbox`
> 
> There's a runtime exception after entering any prompt into the tool:
> 
> ```
> Exception while updating files:
> module 'litellm.llms.anthropic' has no attribute 'AnthropicError'
> Traceback (most recent call last):
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/coders/base_coder.py", line 1804, in apply_updates
>     edits = self.prepare_to_edit(edits)
>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/coders/base_coder.py", line 1795, in prepare_to_edit
>     self.dirty_commit()
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/coders/base_coder.py", line 1922, in dirty_commit
>     self.repo.commit(fnames=self.need_commit_before_edits)
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/repo.py", line 102, in commit
>     commit_message = self.get_commit_message(diffs, context)
>                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/repo.py", line 187, in get_commit_message
>     commit_message = simple_send_with_retries(
>                      ^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/sendchat.py", line 38, in wrapper
>     retry_exceptions(),
>     ^^^^^^^^^^^^^^^^^^
>   File "/nix/store/9jiyln4fdflxd1jbqb5n68pfmcrjmg6m-aider-chat-0.56.0/lib/python3.11/site-packages/aider/sendchat.py", line 30, in retry_exceptions
>     litellm.llms.anthropic.AnthropicError,
>     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> AttributeError: module 'litellm.llms.anthropic' has no attribute 'AnthropicError'
> ```

Was able to reproduce.

> `requirements.txt` asks for [litellm==1.44.7](https://github.com/paul-gauthier/aider/blob/v0.56.0/requirements.txt#L97) so possibly #340757 is what breaks aider

I went through litellm's recent changes and indeed they changed something related to `litellm.llms.anthropic`. I'm not sure what would be the best way to proceed. Probably starting by opening a new issue I guess.

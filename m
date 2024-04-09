From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package collision for llama-index
Date: Tue, 09 Apr 2024 10:49:36 +0000
Message-ID: <300426.c2044700739@nixpkgs.nixlore.dev>
In-Reply-To: <300426@nixpkgs.nixlore.dev>
References: <300426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300426#issuecomment-2044700739
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glances I would say that we need a a stricter separation of the CLI and module part of `llama-index-cli`. A work-around could be replace `llama-index` (which is a basically a meta package) with what you need.

```nix
[...]
              with ps; [
                llama-index-agent-openai
                llama-index-core
                llama-index-embeddings-openai
                llama-index-indices-managed-llama-cloud
                llama-index-legacy
                llama-index-llms-openai
                llama-index-multi-modal-llms-openai
                llama-index-program-openai
                llama-index-question-gen-openai
                llama-index-readers-file
                llama-index-readers-llama-parse
              ]))
[...]
```

I'm not sure how it will go without `llama-index-cli` but could help to get it going, though.

Thanks for the feedback. As the effort to get `llama-index` into Nixpkgs is only a few weeks old all feedback is highly appreciated.

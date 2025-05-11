From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Sun, 11 May 2025 10:34:06 +0000
Message-ID: <400369.c2869677609@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369#issuecomment-2869677609
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we find someone to implement https://github.com/prettier/prettier/issues/10701?

Otherwise, if we decide that prettier is more important than definition lists, we should drop the [plug-in](https://github.com/NixOS/nixpkgs/blob/797c149b3edda00e63ae60499f62fb8979197582/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py#L14) and switch to regular lists:

```markdown
- _foo_:

  bar
```

The proposed syntax is unacceptable without changes to our parser, since, in addition to improperly not nesting the successive paragraphs of definitions as [mentioned by Wolfgang](https://github.com/NixOS/nixpkgs/pull/400369#issuecomment-2869663955), it will likely produce messed up HTML (single-item definition list in each list item).

From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.wgpu-py: 0.21.1 -> 0.22.2
Date: Mon, 30 Jun 2025 08:27:58 +0000
Message-ID: <402163.c3018257885@nixpkgs.nixlore.dev>
In-Reply-To: <402163@nixpkgs.nixlore.dev>
References: <402163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402163#issuecomment-3018257885
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just sanity-checked; the tests passed with 24.0.3.1, but fail on 25.0.2.1.
The reason for this is that a lib they use, `naga`, has changed module structure so that this diff occurs
```diff
  Shader validation error: Entry point fs_main at Vertex is invalid
    ┌─ :9:16
    │
  9 │         return vec3<f32>(1.0, 0.0, 1.0);
-   │                ^^^^^^^^^^^^^^^^^^^^^^^^ naga::Expression [8]
+   │                ^^^^^^^^^^^^^^^^^^^^^^^^ naga::ir::Expression [8]
```
The newest commit substitutes this string, so tests now pass again.

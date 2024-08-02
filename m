From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Fri, 02 Aug 2024 13:11:57 +0000
Message-ID: <314998.c2265378210@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2265378210
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reorder I think
 
Done

> QEMU [doesn't need the texinfo dependency](https://gitlab.com/qemu-project/qemu/-/commit/df07c72a74fd43bfc1e6431a19eb3252a3cfe1dd)

Also removed that.

--- 

> > > I don't really like how complicated all the option defaults are becoming

> >    Agreed. I don't like putting them into all-packages though.

> Why not? That's how lots of other packages do it.

There's a lot of overrides, you'll need them twice (qemu-utils + qemu-user), and in case of hostCpuTargets, they're also fairly complex. Putting that into a 41k line file, instead of 300 line file its actually related to, seems counterproductive.

From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Tue, 02 Apr 2024 17:15:14 +0000
Message-ID: <299464.c2032611481@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2032611481
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can people having similar issues tell your hardware, and tell if you have out of tree kernel modules (I have ZFS for instance… do you as well?) to see if there is a pattern? I tried to report to the linux kernel, and they told me:

> Thx for the report, but the sad reality is: I doubt that any kernel
developer will look into the report unless you perform a bisection to
find the change that causes the problem. That's because the report lacks
details and this kind of problem can be caused by various areas of the
kernels, so none of the developer will feel responsible to take a closer
look. From a quick look into your log it seems you are also using
out-of-tree drivers that taint the kernel, which is another reason why
it's unlikely that anyone will take a closer look.
>
> For further details on reporting issues and mistakes many people make
(and you might want to avoid in case you want to submit a improve
report), see:
>
> https://docs.kernel.org/admin-guide/reporting-issues.html
> https://linux-regtracking.leemhuis.info/post/frequent-reasons-why-linux-kernel-bug-reports-are-ignored/

But since it is quite random : it does not always occurs, and I just tried 6.1 and got some issues, but weird, like it drained 20% of battery but stopped draining at some points. Also, it takes time with my current strategy (waiting for the battery to drain is not really optimal…) Hence, it is not so easy to bisect… If you have more success with finding a deterministic test & bisecting, please let us know.

From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Tue, 15 Jul 2025 21:02:04 +0000
Message-ID: <424934.rc2208671843@nixpkgs.nixlore.dev>
In-Reply-To: <424934.rc2203548495@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.rc2203548495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2208671843
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
> @@ -61,15 +74,34 @@ in
> [...]
>        description = "VictoriaLogs logs database";
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        startLimitBurst = 5;
>  
>        serviceConfig = {
> -        ExecStart = escapeShellArgs startCLIList;
> +        ExecStart = escapeShellArgs (

okay, interestingly this breaks loading the secrets, not yet 100% sure why, but using `escapeSystemdExecArgs` results in failing 

edit:
So after acutally checking what `escapeSystemdExecArgs`  does i am disagreeing in using it.

It does add `"` around pathes, which is fine, keeps strings and ints as it is and if it finds any `%` or `$` it replaces it with the corresponding escape character. 

That results in the situation that `-remoteWrite.tmpDataPath=%C/vlagent/remote_write_tmp` gets escaped to `-remoteWrite.tmpDataPath=%%C/vlagent/remote_write_tmp` breaking the total logic of passing arguments to systemd in that case.

As i am not 100% aware what the actual use case scenario of that helper is, i can not really tell if that is a bad  implementation, I think it should at least leave the placeholder dirs as they are (as they are magic words for systemd).
So i will revert to something back that is not using   `escapeSystemdExecArgs`
But ill create an issue for that. --> #425577

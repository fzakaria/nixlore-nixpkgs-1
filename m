From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedtool: fix build with gcc 13
Date: Fri, 27 Dec 2024 10:12:15 +0000
Message-ID: <368504.c2563541157@nixpkgs.nixlore.dev>
In-Reply-To: <368504@nixpkgs.nixlore.dev>
References: <368504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368504#issuecomment-2563541157
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems ok. whether an int or a pointer I believe that both are treated as the same size for a variadic function, and it is sign extended with `intptr_t` so that LGTM.

tho I think the spec only says things are promoted to ints and don't think that anything says int -> 8 bytes eventho that seems what happens on x64 linux. I might just split it into two function calls and just not have to think about it

```diff
diff --git a/schedtool.c b/schedtool.c
index d55f9ce..76ab472 100644
--- a/schedtool.c
+++ b/schedtool.c
@@ -422,19 +422,17 @@ int set_process(pid_t pid, int policy, int prio)
 	struct sched_param p;
 	int ret;
 
-	char *msg1="could not set PID %d to %s";
-	char *msg2="could not set PID %d to raw policy #%d";
-
 	p.sched_priority=prio;
 
 	/* anything other than 0 indicates error */
 	if((ret=sched_setscheduler(pid, policy, &p))) {
 
                 /* la la pointer mismatch .. lala */
-		decode_error((CHECK_RANGE_POLICY(policy) ? msg1 : msg2),
-			     pid,
-			     (CHECK_RANGE_POLICY(policy) ? TAB[policy] : policy)
-			    );
+		if (CHECK_RANGE_POLICY(policy)) {
+			decode_error("could not set PID %d to %s", pid, TAB[policy]);
+                } else {
+			decode_error("could not set PID %d to raw policy #%d", pid, policy);
+                }
 		return(ret);
 	}
 	return(0);
```

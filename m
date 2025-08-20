From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Wed, 20 Aug 2025 12:56:44 +0000
Message-ID: <350183.c3206227174@nixpkgs.nixlore.dev>
In-Reply-To: <350183@nixpkgs.nixlore.dev>
References: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183#issuecomment-3206227174
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting in the time to create a proper solution!

In the meantime, if anyone finds their way here looking for a minimal workaround to just "make it run, on Kubernetes, now", here's my current workaround:

just use
```nix
(pkgs.nextflow.overrideAttrs {patches = [./k8s_bash.patch];})
```
as the package with `k8s_bash.patch` being
```diff
diff --git a/modules/nextflow/src/main/groovy/nextflow/k8s/model/PodSpecBuilder.groovy b/modules/nextflow/src/main/groovy/nextflow/k8s/model/PodSpecBuilder.groovy
index 82d661725..31ea55ec6 100644
--- a/modules/nextflow/src/main/groovy/nextflow/k8s/model/PodSpecBuilder.groovy
+++ b/modules/nextflow/src/main/groovy/nextflow/k8s/model/PodSpecBuilder.groovy
@@ -170,6 +170,7 @@ class PodSpecBuilder {
         if( cmd==null ) return this
         assert cmd instanceof List || cmd instanceof CharSequence, "Missing or invalid K8s command parameter: $cmd"
         this.command = cmd instanceof List ? cmd as List<String> : ['/bin/bash','-c', cmd.toString()]
+        this.command[0] = this.command[0].replaceAll('^/nix/store/.*/bin/'+'bash$', '/bin/'+'bash')
         return this
     }
 
@@ -177,6 +178,7 @@ class PodSpecBuilder {
         if( args==null ) return this
         assert args instanceof List || args instanceof CharSequence, "Missing or invalid K8s args parameter: $args"
         this.args = args instanceof List ? args as List<String> : ['/bin/bash','-c', args.toString()]
+        this.args[0] = this.args[0].replaceAll('^/nix/store/.*/bin/'+'bash$', '/bin/'+'bash')
         return this
     }
 
```

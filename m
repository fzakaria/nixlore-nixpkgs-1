From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix css issue with patch file
Date: Wed, 10 Jul 2024 08:45:16 +0000
Message-ID: <326040.rc1671877000@nixpkgs.nixlore.dev>
In-Reply-To: <326040.patch.dd42ff820e5b@nixpkgs.nixlore.dev>
References: <326040@nixpkgs.nixlore.dev> <326040.patch.dd42ff820e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326040#discussion_r1671877000
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/scroll-width-fix.patch b/pkgs/by-name/br/bruno/scroll-width-fix.patch
> @@ -0,0 +1,38 @@
> [...]
> +-    }
> +-  }
> +-
> +-
> +   // codemirror
> +   .CodeMirror {
> +     .cm-variable-valid {
> +

The build issue is caused by trimmed spaces in the patch file, adding them back fixes it.. Also why is `globalStyles.js` renamed to `globalStyles-darwin.js` does bruno even use that file if it's named differently?

```suggestion
diff --git a/packages/bruno-app/src/globalStyles.js b/packages/bruno-app/src/globalStyles.js
index c2b16781..936449ed 100644
--- a/packages/bruno-app/src/globalStyles.js
+++ b/packages/bruno-app/src/globalStyles.js
@@ -163,32 +163,6 @@ const GlobalStyle = createGlobalStyle`
   }
 
 
-  // scrollbar styling
-  // the below media query target non-macos devices
-  // (macos scrollbar styling is the ideal style reference)
-  @media not all and (pointer: coarse) {
-    * {
-      scrollbar-width: thin;
-      scrollbar-color: ${(props) => props.theme.scrollbar.color};
-    }
-    
-    *::-webkit-scrollbar {
-      width: 5px;
-    }
-    
-    *::-webkit-scrollbar-track {
-      background: transparent;
-      border-radius: 5px;
-    }
-    
-    *::-webkit-scrollbar-thumb {
-      background-color: ${(props) => props.theme.scrollbar.color};
-      border-radius: 14px;
-      border: 3px solid ${(props) => props.theme.scrollbar.color};
-    }
-  }
-
-
   // codemirror
   .CodeMirror {
     .cm-variable-valid {
```

From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 11:25:52 +0000
Message-ID: <323355.c2306889008@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2306889008
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch for missing theme:

```
diff --git a/shell/callbacks.c b/shell/callbacks.c
index 07900e9..0d8a7af 100644
--- a/shell/callbacks.c
+++ b/shell/callbacks.c
@@ -145,7 +145,7 @@ void cb_disable_theme()
 {
     Shell *shell = shell_get_main_shell();
     // *shelltree=shell->tree;
-    char theme_st[200];
+    char theme_st[400];
     GKeyFile *key_file = g_key_file_new();
 #if GTK_CHECK_VERSION(3, 0, 0)
     GtkCssProvider *provider;
@@ -185,9 +185,9 @@ void cb_disable_theme()
 #if GTK_CHECK_VERSION(3, 0, 0)
     if(params.theme>0){//enable
        if(params.darkmode){
-          sprintf(theme_st,"window.background {background-image: url(\"/usr/share/hardinfo2/pixmaps/bg%d_dark.jpg\"); background-repeat: no-repeat; background-size:100%% 100%%; }",params.theme);
+          sprintf(theme_st,"window.background {background-image: url(\"%s/pixmaps/bg%d_dark.jpg\"); background-repeat: no-repeat; background-size:100%% 100%%; }",params.path_data,params.theme);
        }else{
-           sprintf(theme_st,"window.background {background-image: url(\"/usr/share/hardinfo2/pixmaps/bg%d_light.jpg\"); background-repeat: no-repeat; background-size:100%% 100%%; }",params.theme);
+          sprintf(theme_st,"window.background {background-image: url(\"%s/pixmaps/bg%d_light.jpg\"); background-repeat: no-repeat; background-size:100%% 100%%; }",params.path_data,params.theme);
        }
        gtk_css_provider_load_from_data(provider, theme_st, -1, NULL);
        if(shell->window) gtk_style_context_add_provider(gtk_widget_get_style_context(shell->window), GTK_STYLE_PROVIDER(provider), GTK_STYLE_PROVIDER_PRIORITY_APPLICATION);
```

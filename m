From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xrdp: fix patch for dynamic config
Date: Mon, 22 Apr 2024 14:34:49 +0000
Message-ID: <306013.patch.77ca72a9ff4f@nixpkgs.nixlore.dev>
In-Reply-To: <306013@nixpkgs.nixlore.dev>
References: <306013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306013/commits/77ca72a9ff4f470cc48a2f6db7467b2f0f8d9723
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/xrdp/default.nix        |   2 +-
 .../remote/xrdp/dynamic_config.patch          | 116 ++++++++----------
 2 files changed, 54 insertions(+), 64 deletions(-)

diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index b44ec176f520..c3a339567017 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -91,7 +91,7 @@ let
     ];
 
     postPatch = ''
-      substituteInPlace sesman/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
+      substituteInPlace sesman/sesexec/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
 
       substituteInPlace configure.ac --replace /usr/include/ ""
     '';
diff --git a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
index d53e44055a9e..ce2fa4844518 100644
--- a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
+++ b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
@@ -1,8 +1,8 @@
 diff --git a/common/xrdp_client_info.h b/common/xrdp_client_info.h
-index f45195e8..b87ae64e 100644
+index 0516f63c..d0d2658e 100644
 --- a/common/xrdp_client_info.h
 +++ b/common/xrdp_client_info.h
-@@ -148,6 +148,9 @@ struct xrdp_client_info
+@@ -175,6 +175,9 @@ struct xrdp_client_info
  
      char certificate[1024];
      char key_file[1024];
@@ -13,7 +13,7 @@ index f45195e8..b87ae64e 100644
      /* X11 keyboard layout - inferred from keyboard type/subtype */
      char model[16];
 diff --git a/libxrdp/xrdp_rdp.c b/libxrdp/xrdp_rdp.c
-index d08f068a..cc7a173d 100644
+index deefd7a1..bd61efdd 100644
 --- a/libxrdp/xrdp_rdp.c
 +++ b/libxrdp/xrdp_rdp.c
 @@ -27,6 +27,7 @@
@@ -116,10 +116,10 @@ index d08f068a..cc7a173d 100644
                   && g_strlen(value) > 0)
          {
 diff --git a/libxrdp/xrdp_sec.c b/libxrdp/xrdp_sec.c
-index 8fa34aea..da94cf95 100644
+index f2d1a4d4..5178cbf8 100644
 --- a/libxrdp/xrdp_sec.c
 +++ b/libxrdp/xrdp_sec.c
-@@ -371,7 +371,6 @@ xrdp_load_keyboard_layout(struct xrdp_client_info *client_info)
+@@ -369,7 +369,6 @@ xrdp_load_keyboard_layout(struct xrdp_client_info *client_info)
      char *item = (char *)NULL;
      char *value = (char *)NULL;
      char *q = (char *)NULL;
@@ -127,7 +127,7 @@ index 8fa34aea..da94cf95 100644
      char rdp_layout[256] = { 0 };
  
      const struct xrdp_keyboard_overrides *ko =
-@@ -419,10 +418,9 @@ xrdp_load_keyboard_layout(struct xrdp_client_info *client_info)
+@@ -417,10 +416,9 @@ xrdp_load_keyboard_layout(struct xrdp_client_info *client_info)
          client_info->keyboard_subtype = 1;
      }
  
@@ -140,7 +140,7 @@ index 8fa34aea..da94cf95 100644
  
      if (fd >= 0)
      {
-@@ -594,7 +592,7 @@ xrdp_load_keyboard_layout(struct xrdp_client_info *client_info)
+@@ -592,7 +590,7 @@ xrdp_load_keyboard_layout(struct xrdp_client_info *client_info)
      else
      {
          LOG(LOG_LEVEL_ERROR, "xrdp_load_keyboard_layout: error opening %s",
@@ -149,7 +149,7 @@ index 8fa34aea..da94cf95 100644
      }
  }
  
-@@ -2759,7 +2757,6 @@ xrdp_sec_incoming(struct xrdp_sec *self)
+@@ -2819,7 +2817,6 @@ xrdp_sec_incoming(struct xrdp_sec *self)
      int index = 0;
      char *item = NULL;
      char *value = NULL;
@@ -157,7 +157,7 @@ index 8fa34aea..da94cf95 100644
  
      iso = self->mcs_layer->iso_layer;
  
-@@ -2805,19 +2802,17 @@ xrdp_sec_incoming(struct xrdp_sec *self)
+@@ -2865,19 +2862,17 @@ xrdp_sec_incoming(struct xrdp_sec *self)
              LOG(LOG_LEVEL_DEBUG, "Using RDP security, and "
                  "reading the server configuration");
  
@@ -180,18 +180,10 @@ index 8fa34aea..da94cf95 100644
                  list_delete(values);
                  return 1;
 diff --git a/sesman/libsesman/sesman_config.c b/sesman/libsesman/sesman_config.c
-index 61e9e403..0466f61a 100644
+index 9e3d9e72..0d2475a3 100644
 --- a/sesman/libsesman/sesman_config.c
 +++ b/sesman/libsesman/sesman_config.c
-@@ -34,6 +34,7 @@
- #include "sesman.h"
- #include "log.h"
- #include "string_calls.h"
-+#include <string.h>
- //#include "chansrv/chansrv_common.h"
- 
- /***************************************************************************//**
-@@ -47,11 +48,10 @@
+@@ -171,7 +171,7 @@ config_output_policy_string(unsigned int value,
   *
   */
  static int
@@ -200,41 +192,39 @@ index 61e9e403..0466f61a 100644
                      struct list *param_v)
  {
      int i;
--    int length;
-     char *buf;
- 
-     list_clear(param_v);
-@@ -127,13 +127,12 @@ config_read_globals(int file, struct config_sesman *cf, struct list *param_n,
-         g_free(cf->default_wm);
+@@ -249,14 +249,12 @@ config_read_globals(int file, struct config_sesman *cf, struct list *param_n,
          cf->default_wm = g_strdup("startwm.sh");
      }
--    /* if default_wm doesn't begin with '/', it's a relative path to XRDP_CFG_PATH */
-+    /* if default_wm doesn't begin with '/', it's a relative path to base_dir */
+     /* if default_wm doesn't begin with '/', it's a relative path to
+-     * XRDP_CFG_PATH */
++     * base_dir */
      if (cf->default_wm[0] != '/')
      {
          /* sizeof operator returns string length including null terminator  */
--        length = sizeof(XRDP_CFG_PATH) + g_strlen(cf->default_wm) + 1; /* '/' */
--        buf = (char *)g_malloc(length, 0);
+-        int length = (sizeof(XRDP_CFG_PATH) +
+-                      g_strlen(cf->default_wm) + 1); /* '/' */
+-        char *buf = (char *)g_malloc(length, 0);
 -        g_sprintf(buf, "%s/%s", XRDP_CFG_PATH, cf->default_wm);
-+        buf = (char *)g_malloc(g_strlen(base_dir) + 1 + g_strlen(cf->default_wm) + 1, 0);
++        char *buf = (char *)g_malloc(g_strlen(base_dir) + 1 + g_strlen(cf->default_wm) + 1, 0);
 +        g_sprintf(buf, "%s/%s", base_dir, cf->default_wm);
          g_free(cf->default_wm);
-         cf->default_wm = g_strdup(buf);
-         g_free(buf);
-@@ -151,10 +150,8 @@ config_read_globals(int file, struct config_sesman *cf, struct list *param_n,
-     /* if reconnect_sh doesn't begin with '/', it's a relative path to XRDP_CFG_PATH */
+         cf->default_wm = buf;
+     }
+@@ -270,11 +268,8 @@ config_read_globals(int file, struct config_sesman *cf, struct list *param_n,
+      * XRDP_CFG_PATH */
      if (cf->reconnect_sh[0] != '/')
      {
 -        /* sizeof operator returns string length including null terminator  */
--        length = sizeof(XRDP_CFG_PATH) + g_strlen(cf->reconnect_sh) + 1; /* '/' */
--        buf = (char *)g_malloc(length, 0);
+-        int length = (sizeof(XRDP_CFG_PATH) +
+-                      g_strlen(cf->reconnect_sh) + 1); /* '/' */
+-        char *buf = (char *)g_malloc(length, 0);
 -        g_sprintf(buf, "%s/%s", XRDP_CFG_PATH, cf->reconnect_sh);
-+        buf = (char *)g_malloc(g_strlen(base_dir) + 1 + g_strlen(cf->reconnect_sh) + 1, 0);
-+        g_sprintf(buf, "%s/%s", base_dir, cf->reconnect_sh);     
++        char *buf = (char *)g_malloc(g_strlen(base_dir) + 1 + g_strlen(cf->reconnect_sh) + 1, 0);
++        g_sprintf(buf, "%s/%s", base_dir, cf->reconnect_sh);
          g_free(cf->reconnect_sh);
-         cf->reconnect_sh = g_strdup(buf);
-         g_free(buf);
-@@ -511,6 +508,7 @@ struct config_sesman *
+         cf->reconnect_sh = buf;
+     }
+@@ -580,6 +575,7 @@ struct config_sesman *
  config_read(const char *sesman_ini)
  {
      struct config_sesman *cfg;
@@ -242,21 +232,21 @@ index 61e9e403..0466f61a 100644
      int all_ok = 0;
  
      if ((cfg = g_new0(struct config_sesman, 1)) != NULL)
-@@ -532,8 +530,10 @@ config_read(const char *sesman_ini)
+@@ -601,8 +597,10 @@ config_read(const char *sesman_ini)
                  param_v->auto_free = 1;
+                 all_ok = 1;
  
-                 /* read global config */
+-                /* read global config */
 -                config_read_globals(fd, cfg, param_n, param_v);
--
++                /* read config */
 +                g_strcpy(cfg_dir, sesman_ini);
 +                *(strrchr(cfg_dir, '/')) = 0;  // cfg_file validated to contain '/'
-+            
 +                config_read_globals(cfg_dir, fd, cfg, param_n, param_v);
-                 /* read Xvnc/X11rdp/Xorg parameter list */
+ 
+                 /* read Xvnc/Xorg parameter list */
                  config_read_vnc_params(fd, cfg, param_n, param_v);
-                 config_read_rdp_params(fd, cfg, param_n, param_v);
 diff --git a/xrdp/lang.c b/xrdp/lang.c
-index e4c18077..06f92997 100644
+index ad81e360..6dc88d7e 100644
 --- a/xrdp/lang.c
 +++ b/xrdp/lang.c
 @@ -229,7 +229,7 @@ km_read_section(int fd, const char *section_name, struct xrdp_key_info *keymap)
@@ -266,9 +256,9 @@ index e4c18077..06f92997 100644
 -get_keymaps(int keylayout, struct xrdp_keymap *keymap)
 +get_keymaps(const char* keymaps_path, int keylayout, struct xrdp_keymap *keymap)
  {
-     int fd;
      int basic_key_layout = keylayout & 0x0000ffff;
-@@ -239,21 +239,21 @@ get_keymaps(int keylayout, struct xrdp_keymap *keymap)
+     char *filename;
+@@ -238,21 +238,21 @@ get_keymaps(int keylayout, struct xrdp_keymap *keymap)
      filename = (char *)g_malloc(256, 0);
  
      /* check if there is a keymap file e.g. km-e00100411.ini */
@@ -294,10 +284,10 @@ index e4c18077..06f92997 100644
  
      if (g_file_exist(filename))
 diff --git a/xrdp/xrdp.c b/xrdp/xrdp.c
-index e91672fb..37cef0c0 100644
+index b2f94920..0cb2fd0d 100644
 --- a/xrdp/xrdp.c
 +++ b/xrdp/xrdp.c
-@@ -384,7 +384,6 @@ xrdp_sanity_check(void)
+@@ -247,7 +247,6 @@ xrdp_sanity_check(void)
  {
      int intval = 1;
      int host_be;
@@ -305,7 +295,7 @@ index e91672fb..37cef0c0 100644
  
      /* check compiled endian with actual endian */
      host_be = !((int)(*(unsigned char *)(&intval)));
-@@ -429,12 +428,6 @@ xrdp_sanity_check(void)
+@@ -286,12 +285,6 @@ xrdp_sanity_check(void)
          return 1;
      }
  
@@ -319,23 +309,23 @@ index e91672fb..37cef0c0 100644
  }
  
 diff --git a/xrdp/xrdp.h b/xrdp/xrdp.h
-index 36d8f87a..687b9dd5 100644
+index b2a8ae97..7699f739 100644
 --- a/xrdp/xrdp.h
 +++ b/xrdp/xrdp.h
-@@ -380,7 +380,7 @@ get_char_from_scan_code(int device_flags, int scan_code, int *keys,
+@@ -435,7 +435,7 @@ get_char_from_scan_code(int device_flags, int scan_code, int *keys,
                          int caps_lock, int num_lock, int scroll_lock,
                          struct xrdp_keymap *keymap);
  int
 -get_keymaps(int keylayout, struct xrdp_keymap *keymap);
 +get_keymaps(const char* keymaps_path, int keylayout, struct xrdp_keymap *keymap);
  
- /* xrdp_login_wnd.c */
  int
+ km_load_file(const char *filename, struct xrdp_keymap *keymap);
 diff --git a/xrdp/xrdp.ini.in b/xrdp/xrdp.ini.in
-index 3b6340f8..c05e2930 100644
+index 11ecada6..e98f0509 100644
 --- a/xrdp/xrdp.ini.in
 +++ b/xrdp/xrdp.ini.in
-@@ -52,6 +52,12 @@ crypt_level=high
+@@ -55,6 +55,12 @@ crypt_level=high
  ; openssl req -x509 -newkey rsa:2048 -nodes -keyout key.pem -out cert.pem -days 365
  certificate=
  key_file=
@@ -349,12 +339,12 @@ index 3b6340f8..c05e2930 100644
  ; set SSL protocols
  ; can be comma separated list of 'SSLv3', 'TLSv1', 'TLSv1.1', 'TLSv1.2', 'TLSv1.3'
 diff --git a/xrdp/xrdp_wm.c b/xrdp/xrdp_wm.c
-index 94691582..602b3ca6 100644
+index 33c360e4..ad9197de 100644
 --- a/xrdp/xrdp_wm.c
 +++ b/xrdp/xrdp_wm.c
-@@ -64,7 +64,7 @@ xrdp_wm_create(struct xrdp_process *owner,
+@@ -109,7 +109,7 @@ xrdp_wm_create(struct xrdp_process *owner,
+     self->log->auto_free = 1;
      self->mm = xrdp_mm_create(self);
-     self->default_font = xrdp_font_create(self);
      /* this will use built in keymap or load from file */
 -    get_keymaps(self->session->client_info->keylayout, &(self->keymap));
 +    get_keymaps(client_info->keymaps_path, self->session->client_info->keylayout, &(self->keymap));
@@ -362,10 +352,10 @@ index 94691582..602b3ca6 100644
      self->target_surface = self->screen;
      self->current_surface_index = 0xffff; /* screen */
 diff --git a/xup/xup.c b/xup/xup.c
-index e67d9477..8bc718a0 100644
+index fc96c58f..d312e90d 100644
 --- a/xup/xup.c
 +++ b/xup/xup.c
-@@ -318,7 +318,7 @@ lib_mod_event(struct mod *mod, int msg, tbus param1, tbus param2,
+@@ -285,7 +285,7 @@ lib_mod_event(struct mod *mod, int msg, tbus param1, tbus param2,
                      msg param1 param2 param3 param4
                      15  0      65507  29     0
                      16  0      65507  29     49152 */

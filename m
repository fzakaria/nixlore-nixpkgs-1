From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: 3.2.2 -> 3.3.1
Date: Sun, 20 Jul 2025 14:55:17 +0000
Message-ID: <424973.c3094584231@nixpkgs.nixlore.dev>
In-Reply-To: <424973@nixpkgs.nixlore.dev>
References: <424973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424973#issuecomment-3094584231
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just quickly tried it via nix review, and when I start the amarok package I get an error:
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
**********************************************************************************************
** AMAROK WAS STARTED IN NORMAL MODE. IF YOU WANT TO SEE DEBUGGING INFORMATION, PLEASE USE: **
** amarok --debug                                                                           **
**********************************************************************************************

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.023: gst_object_ref_sink: assertion 'object != NULL' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.023: gst_element_get_bus: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.023: gst_bus_set_sync_handler: assertion 'GST_IS_BUS (bus)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.023: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.023: gst_object_unref: assertion 'object != NULL' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.024: g_object_set: assertion 'G_IS_OBJECT (object)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.024: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.024: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.025: invalid (NULL) pointer instance

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.025: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_link_pads_full: assertion 'GST_IS_ELEMENT (dest)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_sync_state_with_parent: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_link_pads_full: assertion 'GST_IS_ELEMENT (dest)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_link_pads_filtered: assertion 'GST_IS_ELEMENT (src)' failed

(amarok:694196): GStreamer-WARNING **: 16:53:29.025: Trying to link elements tee and analyzer-queue that don't share a common ancestor: analyzer-queue hasn't been added to a bin or pipeline, and tee is in bin-with-extra

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_get_static_pad: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_ghost_pad_new: assertion 'GST_IS_PAD (target)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_pad_set_active: assertion 'GST_IS_PAD (pad)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_add_pad: assertion 'GST_IS_PAD (pad)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_object_unref: assertion 'object != NULL' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:29.025: g_object_set: assertion 'G_IS_OBJECT (object)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:29.025: gst_element_query: assertion 'GST_IS_ELEMENT (element)' failed
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_importer-itunes.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_service_ampache.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_collection-daapcollection.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_service_magnatunestore.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_importer-fastforward.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_collection-umscollection.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_collection-mysqlcollection.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_importer-banshee.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_storage-mysqlserverstorage.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_collection-mtpcollection.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_collection-playdarcollection.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_importer-rhythmbox.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_importer-clementine.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_importer-amarok.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_service_lastfm.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_service_opmldirectory.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_storage-mysqlestorage.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/g5kc05xbbkywzfqg05wihsvj558gf0j9-system-path/lib/qt-5.15.16/plugins/amarok_collection-audiocdcollection.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
Got ERROR: "Can't open and lock privilege tables: Table 'mysql.servers' doesn't exist" errno: 2000

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.420: gst_element_get_state: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.421: gst_element_get_state: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.421: gst_element_get_state: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.435: gst_element_get_state: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:31.477: g_object_get: assertion 'G_IS_OBJECT (object)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.477: gst_element_get_state: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.477: gst_element_get_state: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GStreamer-CRITICAL **: 16:53:31.477: gst_element_query_duration: assertion 'GST_IS_ELEMENT (element)' failed

(amarok:694196): GLib-GObject-CRITICAL **: 16:53:31.478: g_object_get: assertion 'G_IS_OBJECT (object)' failed
Cannot mix incompatible Qt library (6.9.0) with this library (6.9.1)
KCrash: Application '.amarok-wrapped' crashing... crashRecursionCounter = 2
Aborted (core dumped)
```
I tried to do `export HOME=/tmp/foo` to avoid to use my own settings, but same error. I'm also surprised, why does the error message mentions qt-5?

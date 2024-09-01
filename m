From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 01 Sep 2024 09:40:32 +0000
Message-ID: <310474.c2323258110@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2323258110
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the errors I'm now getting when running `todesk`:
```
install exception handler
sciter_new set gtk_layout_new
Fontconfig error: "/etc/fonts/fonts.conf", line 5: not well-formed (invalid token)
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
sciter_new set gtk_layout_new

(ToDesk:2111): Gtk-WARNING **: 11:35:33.670: Attempting to add a widget with type GtkLayout to a container of type GtkWindow, but the widget is already inside a container of type GtkWindow, please remove the widget from its existing container first.
sciter_new set gtk_layout_new

(ToDesk:2111): Gtk-WARNING **: 11:35:33.762: Attempting to add a widget with type GtkLayout to a container of type GtkWindow, but the widget is already inside a container of type GtkWindow, please remove the widget from its existing container first.
open Todesk_Printer failed!!!
[debug]1[debug]3[debug]4[debug]6[debug]13sciter_new set gtk_layout_new
fusermount: failed to unmount /tmp/fuse: Operation not permitted
fusermount: mount failed: Operation not permitted
** Message: 11:35:34.797: Connecting to org.freedesktop.Tracker3.Miner.Files
Fontconfig error: "/etc/fonts/fonts.conf", line 5: not well-formed (invalid token)
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
[setting] functionRightToast =
[setting]speed_limits :{"docTransferAdv":{"linkblue":"uc.todesk.com","bluebutton":"רҵ","greybutton":"ʹ","text":"ǰǰרҵ","trigger":1,"title":"","picture":"https://todeskcdnspeed.todesk.com/202208031416415e5502d2615208.png","linkgrey":""},"speedLimits_tryPro":{"speedLimitsCycle":[{"tcp":10,"docTransferLicode":10,"docTransfer":10,"days":7,"licode":5,"cycle":1},{"tcp":10,"docTransferLicode":10,"docTransfer":10,"days":7,"licode":5,"cycle":2},{"tcp":10,"docTransferLicode":20,"docTransfer":10,"days":30,"licode":5,"cycle":3}]},"speedLimits_basic":{"free":{"tcp":10,"docTransferLicode":10,"docTransfer":10,"licode":5},"pro":{"tcp":20,"docTransferLicode":20,"docTransfer":20,"licode":20},"tryProDays":7,"ultra":{"tcp":40,"docTransferLicode":40,"docTransfer":40,"licode":40}}}, size: 809
error: list of process IDs must follow -p

Usage:
 ps [options]

 Try 'ps --help <simple|list|output|threads|misc|all>'
  or 'ps --help <s|l|o|t|m|a>'
 for additional help text.

For more details see ps(1).
X11 connection rejected because of wrong authentication.
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified

is exist conn 0Error: View (View([object View])) has no method - SwitchTabNotify
        at @205@33
        at UiShowSettingPages
        at


Error: View (View([object View])) has no method - SwitchTabNotify
        at @205@33
        at UiGoControl
        at



(ToDesk:2111): GLib-GObject-CRITICAL **: 11:36:06.061: invalid cast from 'SciterPopup' to 'GtkWindow'

(ToDesk:2111): Gtk-CRITICAL **: 11:36:06.061: gtk_window_set_transient_for: assertion 'parent == NULL || GTK_IS_WINDOW (parent)' failed
Gdk-Message: 11:36:06.065: Window 0x1d8927c6b000 is a temporary window without parent, application will not be able to position it on screen.

(ToDesk:2111): Gtk-CRITICAL **: 11:36:20.777: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
```
`todesk` starts fine. Most of these errors can be ignored IMHO. But the last GTK error has some relevance: When I try to open the hamburger menu on the top right, or open one of the drop-down selectors, they open for a milisecond on a different part of the screen and then disappear. This is worth investigating, as it really hinders the use of the app.

EDIT:
This is only an issue on gnome. Tested with KDE and there it works fine

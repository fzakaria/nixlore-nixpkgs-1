From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: 0.7.0 -> 0.8.0
Date: Fri, 28 Mar 2025 20:53:27 +0000
Message-ID: <394097.c2762482826@nixpkgs.nixlore.dev>
In-Reply-To: <394097@nixpkgs.nixlore.dev>
References: <394097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394097#issuecomment-2762482826
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing with
```
ssh-tpm-agent> --- FAIL: TestAgent (11.61s)                                                                                                                                                                                          
ssh-tpm-agent>     --- FAIL: TestAgent/agent_password (2.69s)                                                                                                                                                                        
ssh-tpm-agent>         testscript.go:584: # Create an askpass binary (2.626s)                                                                                                                                                        
ssh-tpm-agent>             # Env (0.000s)                                                                                                                                                                                            
ssh-tpm-agent>             # ssh sign file with password (0.026s)                                                                                                                                                                    
ssh-tpm-agent>             > env _ASKPASS_PASSWORD=12345                                                                                                                                                                             
ssh-tpm-agent>             > exec ssh-tpm-agent -d --no-load &agent&                                                                                                                                                                 
ssh-tpm-agent>             > exec ssh-tpm-keygen -N $_ASKPASS_PASSWORD                                                                                                                                                               
ssh-tpm-agent>             [stdout]                                                                                                                                                                                                  
ssh-tpm-agent>             Generating a sealed public/private ecdsa key pair.                                                                                                                                                        
ssh-tpm-agent>             Your identification has been saved in $WORK/.ssh/id_ecdsa.tpm                                                                                                                                             
ssh-tpm-agent>             Your public key has been saved in $WORK/.ssh/id_ecdsa.pub                                                                                                                                                 
ssh-tpm-agent>             The key fingerprint is:                                                                                                                                                                                   
ssh-tpm-agent>             SHA256:R2/kYvYUVA6Qvam5zXwyVnLUAAoy8nDkPgy7lYhVUKc                                                                                                                                                        
ssh-tpm-agent>             The key's randomart image is the color of television, tuned to a dead channel.                                                                                                                            
ssh-tpm-agent>             > exec ssh-tpm-add                                                                                                                                                                                        
ssh-tpm-agent>             [stdout]                                                                                                                                                                                                  
ssh-tpm-agent>             Identity added: $WORK/.ssh/id_ecdsa.tpm (nixbld@localhost)                                                                                                                                                
ssh-tpm-agent>             > stdout id_ecdsa.tpm                                                                                                                                                                                     
ssh-tpm-agent>             > exec ssh-add -l                                                                                                                                                                                         
ssh-tpm-agent>             [stdout]                                                                                                                                                                                                  
ssh-tpm-agent>             256 SHA256:R2/kYvYUVA6Qvam5zXwyVnLUAAoy8nDkPgy7lYhVUKc nixbld@localhost (ECDSA)                                                                                                                           
ssh-tpm-agent>             > stdout ECDSA                                                                                                                                                                                            
ssh-tpm-agent>             > exec ssh-keygen -Y sign -n file -f .ssh/id_ecdsa.pub file_to_sign.txt                                                                                                                                   
ssh-tpm-agent>             [stderr]                                                                                                                                                                                                  
ssh-tpm-agent>             Signing file file_to_sign.txt                                                                                                                                                                             
ssh-tpm-agent>             Couldn't sign message (signer): agent refused operation                                                                                                                                                   
ssh-tpm-agent>             Signing file_to_sign.txt failed: agent refused operation                                                                                                                                                  
ssh-tpm-agent>             [exit status 255]                                                                                                                                                                                         
ssh-tpm-agent>             FAIL: ssh-tpm-agent/testdata/script/agent_password.txt:17: unexpected command failure                                                                                                                     
ssh-tpm-agent>             [background] ssh-tpm-agent -d --no-load: exit status 0                                                                                                                                                    
ssh-tpm-agent>             [stdout]                                                                                                                                                                                                  
ssh-tpm-agent>             time=2025-03-28T20:37:35.030Z level=INFO msg="Listening on socket" path=$WORK/agent.sock                                                                                                                  
ssh-tpm-agent>             time=2025-03-28T20:37:35.042Z level=DEBUG msg="called extensions"                                                                                                                                         
ssh-tpm-agent>             time=2025-03-28T20:37:35.042Z level=DEBUG msg="runnning extension" type=tpm-add-key                                                                                                                       
ssh-tpm-agent>             time=2025-03-28T20:37:35.042Z level=DEBUG msg="called addtpmkey"                                                                                                                                          
ssh-tpm-agent>             time=2025-03-28T20:37:35.045Z level=DEBUG msg="called list"                                                                                                                                               
ssh-tpm-agent>             time=2025-03-28T20:37:35.049Z level=DEBUG msg="called list"                                                                                                                                               
ssh-tpm-agent>             time=2025-03-28T20:37:35.049Z level=DEBUG msg="called signwithflags"                                                                                                                                      
ssh-tpm-agent>             time=2025-03-28T20:37:35.049Z level=DEBUG msg=readkey name=SHA256:R2/kYvYUVA6Qvam5zXwyVnLUAAoy8nDkPgy7lYhVUKc                                                                                             
ssh-tpm-agent>             time=2025-03-28T20:37:35.049Z level=INFO msg="agent 13: failed getting pin for key: no such file or directory"                                                                                            
ssh-tpm-agent>                                                                                                                                                                                                                       
ssh-tpm-agent> FAIL                                                                                                                                                                                                                  
ssh-tpm-agent> FAIL     github.com/foxboron/ssh-tpm-agent/cmd   14.312s                                                                                                                                                              
ssh-tpm-agent> FAIL     
```
